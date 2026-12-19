# Run from anywhere with Ruby and its bundled YAML parser.
require 'yaml'
require 'uri'
require 'pathname'
Dir.chdir(File.expand_path('..', __dir__))

def check(ok, message)
  abort message unless ok
end

def parse_yaml(text, path)
  YAML.safe_load(text)
rescue Psych::Exception => e
  abort "#{path}: #{e.message}"
end

%w[README.md LICENSE SKILL.md agents/openai.yaml CHANGELOG.md
   assets/ProjectOrder.swift assets/IntensityControl.swift
   tests/AppKitChecks.swift tests/ProjectOrderChecks.swift tests/ProjectOrderUITests.swift tests/evaluation-scenarios.md CONTRIBUTING.md SECURITY.md CODE_OF_CONDUCT.md
   .github/PULL_REQUEST_TEMPLATE.md .github/workflows/validate.yml].each do |path|
  check(File.file?(path) && File.size?(path), "Missing or empty file: #{path}")
end
%w[assets/*.swift references/*.md .github/ISSUE_TEMPLATE/*.yml].each do |pattern|
  check(!Dir.glob(pattern).empty?, "Missing files: #{pattern}")
end

header = File.read('SKILL.md')[/\A---\r?\n(.*?)^---\s*$/m, 1]
check(header, 'Missing SKILL.md front matter')
skill = parse_yaml(header, 'SKILL.md')
check(skill.is_a?(Hash) && skill['name'] == 'xezom-macos-accessibility', 'Incorrect skill name')
desc = skill['description']
check(desc.is_a?(String) && desc.strip.size.between?(1, 1024), 'Invalid skill description')

files = Dir.glob('**/*', File::FNM_DOTMATCH).reject { |p| p.start_with?('.git/') || !File.file?(p) }
files.grep(/\.ya?ml$/i).each do |path|
  data = parse_yaml(File.read(path), path)
  check(data.is_a?(Hash), "#{path}: expected YAML mapping")
  if path.start_with?('.github/ISSUE_TEMPLATE/') && File.basename(path) != 'config.yml'
    check(%w[name description body].all? { |k| data.key?(k) } && data['body'].is_a?(Array), "#{path}: invalid issue form")
  end
end
ui = parse_yaml(File.read('agents/openai.yaml'), 'agents/openai.yaml')
check(ui.dig('interface', 'short_description').to_s.size.between?(25, 64), 'Invalid short description')
check(ui.dig('interface', 'default_prompt').to_s.include?('$' + skill['name']), 'Missing skill invocation')
check(ui.dig('policy', 'allow_implicit_invocation') == true, 'Automatic selection must be enabled')

# Check relative inline Markdown paths. External URLs and section anchors are excluded.
root = Pathname.pwd.realpath
files.grep(/\.md$/i).each do |path|
  File.foreach(path).with_index(1) do |line, n|
    line.scan(/\]\(([^\s)]+)\)/).flatten.each do |url|
      next if url.match?(/\A(?:[a-z][a-z0-9+.\-]*:|#)/i)
      local = URI::DEFAULT_PARSER.unescape(url.split(/[?#]/).first)
      dest = Pathname.new(path).dirname.join(local)
      check(dest.exist? && !dest.realpath.relative_path_from(root).each_filename.first.eql?('..'),
            "#{path}:#{n}: missing or external local path #{url}")
    end
  end
end
puts 'Skill metadata, structure, YAML and local Markdown paths passed.'
