class Shared::Navbar < Bridgetown::Component
  def initialize(metadata:, resource:)
    @metadata, @resource = metadata, resource
  end

  def template
    render do
      content = <<~HTML
        <header>
          <img src="#{relative_url '/images/logo.svg'}" alt="Logo" />
        </header>

        <nav>
          <ul>
            <li><a href="#{relative_url '/'}">Home</a></li>
            <li><a href="#{relative_url '/about'}">About</a></li>
            <li><a href="#{relative_url '/posts'}">Posts</a></li>
          </ul>
        </nav>
      HTML

      render html -> { content }
    end
  end
end
