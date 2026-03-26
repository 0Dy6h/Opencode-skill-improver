# Contributing to OpenCode Skill Improver

Thank you for your interest in contributing to OpenCode Skill Improver! This document provides guidelines and information for contributors.

## How to Contribute

### Reporting Issues

1. **Search existing issues** before creating a new one
2. **Use the issue template** when creating new issues
3. **Provide detailed information**:
   - Steps to reproduce
   - Expected behavior
   - Actual behavior
   - Environment details

### Suggesting Enhancements

1. **Open an issue** with the "enhancement" label
2. **Describe the feature** in detail
3. **Explain the use case** and why it's valuable
4. **Consider implementation** if you have ideas

### Code Contributions

#### Prerequisites

- Basic understanding of OpenCode skills
- Familiarity with Markdown
- Git knowledge

#### Development Workflow

1. **Fork the repository**
   ```bash
   git clone https://github.com/yourusername/opencode-skill-improver.git
   cd opencode-skill-improver
   ```

2. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Make your changes**
   - Follow the existing code style
   - Update documentation as needed
   - Add tests if applicable

4. **Test your changes**
   ```bash
   # Test the skill locally
   cp -r . ~/.config/opencode/skills/skill-improver-test
   ```

5. **Commit your changes**
   ```bash
   git add .
   git commit -m "Add: Brief description of your changes"
   ```

6. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

7. **Create a Pull Request**
   - Use the PR template
   - Reference related issues
   - Describe your changes clearly

## Code Style Guidelines

### Markdown Style

- Use consistent heading levels
- Keep lines under 120 characters
- Use proper code blocks with language hints
- Include examples where helpful

### SKILL.md Format

- Follow the existing YAML frontmatter structure
- Keep descriptions clear and concise
- Use third-person language for descriptions
- Include trigger phrases and examples

### File Organization

```
skill-improver/
├── SKILL.md              # Main skill file
├── examples/             # Example templates
├── references/           # Detailed guides
└── scripts/              # Utility scripts
```

## Testing

### Local Testing

1. Install the skill locally:
   ```bash
   cp -r . ~/.config/opencode/skills/skill-improver-test
   ```

2. Test the skill:
   ```bash
   opencode run "Improve my skills"
   ```

3. Verify functionality:
   - Check skill triggering
   - Test evaluation workflow
   - Verify log generation

### Validation Scripts

Use the provided validation scripts:
```bash
bash scripts/verify-update.sh
```

## Documentation

### Updating Documentation

- Update README.md for user-facing changes
- Update CHANGELOG.md for all changes
- Update SKILL.md for skill behavior changes
- Add examples for new features

### Documentation Style

- Use clear, concise language
- Include code examples
- Provide step-by-step instructions
- Use proper Markdown formatting

## Review Process

### Pull Request Review

1. **Automated checks** will run on your PR
2. **Maintainers will review** your changes
3. **Feedback will be provided** if needed
4. **Changes may be requested** before merge

### Review Criteria

- [ ] Code follows style guidelines
- [ ] Documentation is updated
- [ ] Changes are tested
- [ ] No breaking changes (or properly documented)
- [ ] Commit messages are clear

## Community Guidelines

### Code of Conduct

- Be respectful and inclusive
- Provide constructive feedback
- Help others learn and grow
- Follow the project's code of conduct

### Communication

- Use GitHub issues for bugs and features
- Join discussions in pull requests
- Be patient with response times
- Ask questions if unclear

## Getting Help

### Resources

- [OpenCode Documentation](https://opencode.ai)
- [Skill Development Guide](https://github.com/opencode-ai/skill-development)
- [Markdown Guide](https://www.markdownguide.org)

### Contact

- Open an issue for bugs/features
- Join community discussions
- Reach out to maintainers

## Recognition

Contributors will be:
- Listed in the README.md
- Mentioned in release notes
- Given credit in documentation

Thank you for contributing to OpenCode Skill Improver!