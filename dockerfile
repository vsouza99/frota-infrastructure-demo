# --- Estágio 1: Build (Construção) ---
    FROM node:20-alpine AS builder

    WORKDIR /app
    
    # Copia os arquivos de dependências
    COPY package.json package-lock.json* ./
    
    # Instala as dependências
    RUN npm install
    
    # Copia todo o código fonte do projeto
    COPY . .
    
    # Argumentos de Build (Necessário para o Vite ler as variáveis no Coolify)
    ARG VITE_SUPABASE_URL
    ARG VITE_SUPABASE_ANON_KEY
    ENV VITE_SUPABASE_URL=$VITE_SUPABASE_URL
    ENV VITE_SUPABASE_ANON_KEY=$VITE_SUPABASE_ANON_KEY
    
    # Gera a pasta 'dist' otimizada para produção
    RUN npm run build
    
    # --- Estágio 2: Produção (Servidor Web Leve) ---
    FROM nginx:alpine
    
    # Remove a configuração padrão do Nginx para usarmos a nossa
    RUN rm /etc/nginx/conf.d/default.conf
    
    # Copia nossa configuração personalizada (arquivo abaixo)
    COPY nginx.conf /etc/nginx/conf.d/default.conf
    
    # Copia o site construído (pasta dist) para o Nginx servir
    COPY --from=builder /app/dist /usr/share/nginx/html
    
    # Expõe a porta 80
    EXPOSE 80
    
    # Inicia o servidor
    CMD ["nginx", "-g", "daemon off;"]