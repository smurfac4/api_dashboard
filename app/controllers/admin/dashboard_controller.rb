module Admin
  class DashboardController < ApplicationController
    def index
      render html: <<~HTML.html_safe
        <html>
          <head>
            <title>Admin Dashboard</title>
            <style>
              body { font-family: Arial, sans-serif; margin: 40px; }
              a { color: #1867c0; text-decoration: none; }
              a:hover { text-decoration: underline; }
              .panel { border: 1px solid #ddd; border-radius: 8px; padding: 24px; max-width: 800px; }
              .section { margin-bottom: 18px; }
              code { background: #f6f8fa; padding: 4px 8px; border-radius: 4px; }
            </style>
          </head>
          <body>
            <div class="panel">
              <h1>Admin Dashboard</h1>
              <p>Добро пожаловать в админку.</p>
              <div class="section">
                <strong>Полезные ссылки</strong>
                <ul>
                  <li><a href="/admin/users">Пользователи</a></li>
                  <li><a href="/admin/organizations">Организации</a></li>
                  <li><a href="/admin/integrations">Интеграции</a></li>
                  <li><a href="/admin/audit_logs">Аудит логи</a></li>
                </ul>
              </div>
              <p><a href="/">Вернуться на главную</a></p>
            </div>
          </body>
        </html>
      HTML
    end
  end
end
