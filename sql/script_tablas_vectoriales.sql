CREATE EXTENSION IF NOT EXISTS vector;
CREATE TABLE document_chunks (
    id_chunk BIGSERIAL PRIMARY KEY,
    source_type VARCHAR(30) NOT NULL,
    source_id BIGINT NOT NULL,
    chunk_index INTEGER NOT NULL,
    chunk_text TEXT NOT NULL,
    metadata JSONB,
    embedding VECTOR(1536) NOT NULL
);
CREATE INDEX idx_document_chunks_source
ON document_chunks(source_type, source_id);

CREATE INDEX idx_document_chunks_embedding_hnsw
ON document_chunks
USING hnsw (embedding vector_cosine_ops);
