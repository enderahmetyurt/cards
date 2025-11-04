Message.destroy_all
Board.destroy_all

messages = [
  { title: "Building Beautiful Rails Applications: A Design-First Approach", body: "Learn how to create stunning interfaces that users love. This guide covers modern design principles, accessibility standards, and practical implementation strategies for Rails developers." },
  { title: "Component-Driven Development in Modern Rails Apps", body: "Discover how component-based architecture improves code reusability and maintainability. We'll explore ViewComponent, Stimulus controllers, and building a robust component system from scratch." },
  { title: "Crafting Consistent UI Patterns for Rails Applications", body: "Consistency is key to professional applications. This article explores naming conventions, design tokens, and CSS patterns that create a unified visual language across your Rails app." },
  { title: "The Art of Rails UI Engineering: Best Practices", body: "Master the principles of effective UI engineering. From responsive design to performance optimization, learn techniques that separate good apps from great ones." },
  { title: "Responsive Design Patterns for Rails Components", body: "Build components that work flawlessly across all devices. We'll cover Tailwind CSS utilities, container queries, and testing strategies for responsive Rails applications." },
  { title: "Streamlining SaaS Development with Rails UI Components", body: "Accelerate your SaaS development with pre-built, composable UI components. Learn how to structure components for maximum flexibility and minimal duplication." },
  { title: "Design Systems: The Foundation of Professional Rails Apps", body: "Create a comprehensive design system for your Rails application. This guide covers design tokens, component documentation, versioning, and team collaboration best practices." },
  { title: "UI Performance Optimization in Rails Applications", body: "Make your Rails UIs lightning-fast. Explore lazy loading, code splitting, CSS optimization, and Stimulus performance patterns that keep your app snappy." },
  { title: "From Legacy to Modern: Revamping Rails UI Architecture", body: "Modernize outdated Rails UIs without a complete rewrite. Discover incremental refactoring strategies, migration patterns, and tools that make the transition smooth." },
  { title: "Accessibility-First Development with Rails Components", body: "Build inclusive Rails applications from day one. Learn WCAG standards, semantic HTML, ARIA attributes, and testing techniques that make your app usable for everyone." },
  { title: "Building a Professional Component Library for Rails", body: "Scale your Rails project with a custom component library. We'll cover organization, documentation, distribution, and maintaining consistency across your team's components." },
  { title: "UI Engineering Patterns for Scalable Rails Apps", body: "Design your Rails UI architecture for growth. Explore patterns like container/presentational components, state management, and module structures that scale gracefully." }
]

puts "Creating #{Message.count} messages…"
messages.each { Message.create! it }

puts "Create “Messages” board…"
Board.create name: "Messages"

puts "Create columns for board…"
%w[Backlog Read Replied].each { Board::Column.create board: Board.first, name: it }

puts "Randomly assign messages to board's columns…"
Message.all.map { Board::Card.create! resource: it, column: Board::Column.all.sample }

puts "Done 🤙"
