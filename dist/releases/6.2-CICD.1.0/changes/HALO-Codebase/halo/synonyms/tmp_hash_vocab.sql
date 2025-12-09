-- liquibase formatted sql
-- changeset HALO:1764329002067 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\tmp_hash_vocab.sql
-- sqlcl_snapshot src/database/halo/synonyms/tmp_hash_vocab.sql:null:5d450d7aa2835024233012be61507f9dc5233206:create

create or replace editionable synonym halo.tmp_hash_vocab for halodb.vw_tmp_hash_vocab;

