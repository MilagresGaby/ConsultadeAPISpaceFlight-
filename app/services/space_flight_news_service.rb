require 'httparty'
#Service responsavel por buscar artigos da Space Flight News API
#e salva-los no banco de dados
class SpaceFlightNewsService 
 #Configuração da URL base da APi externa
  API_URL = 'https://api.spaceflightnewsapi.net/v4/articles'
#aqui é o ponto de entrada do service
  def import_articles
      response = fetch_articles


      if response.is_a?(Net::HTTPSuccess)
        articles = JSON.parse(response.body)['results']
        save_articles(articles)
      else
        Rails.logger.error("Failed to fetch articles: #{response.code} #{response.message}") #aqui acusara falha caso a requisição falhe
      end
  end

  private
#realiza a requisição HTTP para a API externa e retorna a resposta
  def fetch_articles
    uri = URI(API_URL)
    Net::HTTP.get_response(uri)
  rescue StandardError => e
    Rails.logger.error("Error fetching articles: #{e.message}") #erro na requisição
    nil
  end
#interagir sobre os artigos recebidos e persistir no banco de dados
  def save_articles(articles)
    articles.each do |article|
      Article.create(
        title: article['title'],
        url: article['url'],
        imageUrl: article['imageUrl'],
        newsSite: article['newsSite'],
        summary: article['summary'],
        publishedAt: article['publishedAt']
      )
    end
  end
  rails.logger.info("#{articles.size} articles imported successfully") #log de sucesso
end
#método para salvar os artigos no banco de dados  