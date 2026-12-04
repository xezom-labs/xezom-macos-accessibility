# Switch Control

Trace how someone reaches, operates and leaves each new control through scanning. Replace hover-only disclosure or drag-only rearrangement with a reachable alternative, such as a menu containing Move Up and Move Down. Route both paths through the same action and enabled-state logic.

For a custom container, group related elements to limit scan steps while preserving access to each action. Avoid rebuilding the group on unrelated progress updates. After removing an item, provide a predictable next destination.

Using the person’s configured switches or agreed test setup, scan into a group, select an item, open its actions, cancel and leave the group. Repeat after a state change. Check that scanning resumes in a useful place. Record the input used and distinguish simulated selection from physical switch use. Keyboard traversal alone leaves switch scanning unverified.

See Apple’s [Switch Control guidance](https://developer.apple.com/documentation/accessibility/switch-control).
