class HomeController < ApplicationController
  def index
    render html: <<~HTML.html_safe
      <html>
        <head>
          <title>API Dashboard</title>
          <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            a { color: #1867c0; text-decoration: none; }
            a:hover { text-decoration: underline; }
            .panel { border: 1px solid #ddd; border-radius: 8px; padding: 24px; max-width: 800px; }
            .badge { background: #28a745; color: white; padding: 4px 10px; border-radius: 12px; font-size: 0.9rem; }
          </style>
        </head>
        <body>
          <div class="panel">
            <h1>API Dashboard</h1>
            <p>Добро пожаловать в проект. Здесь есть админка и API.</p>
            <ul>
              <li><a href="/admin">Админка</a></li>
              <li><a href="/api">API описание</a></li>
              <li><a href="/up">Health check</a></li>
            </ul>
            <p class="badge">API app</p>
          </div>
        </body>
      </html>
    HTML
  end

  def api
    render html: <<~HTML.html_safe
      <html>
        <head>
          <title>API Endpoints</title>
          <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            code { background: #f6f8fa; padding: 4px 8px; border-radius: 4px; }
            .panel { border: 1px solid #ddd; border-radius: 8px; padding: 24px; max-width: 900px; }
          </style>
        </head>
        <body>
          <div class="panel">
            <h1>API endpoints</h1>
            <p>Это документация для быстрого просмотра доступных маршрутов.</p>
            <ul>
              <li><code>GET /api/v1/users</code></li>
              <li><code>POST /api/v1/users/authenticate</code></li>
              <li><code>POST /api/v1/users/refresh_token</code></li>
              <li><code>GET /api/v1/organizations</code></li>
              <li><code>GET /api/v1/organizations/:id</code></li>
              <li><code>GET /api/v1/api_keys</code></li>
              <li><code>GET /api/v1/integrations</code></li>
              <li><code>GET /api/v1/data_sources</code></li>
            </ul>
            <p><a href="/">Вернуться на главную</a></p>
          </div>
        </body>
      </html>
    HTML
  end
end
