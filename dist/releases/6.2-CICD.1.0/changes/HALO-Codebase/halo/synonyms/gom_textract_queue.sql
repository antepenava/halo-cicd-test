-- liquibase formatted sql
-- changeset HALO:1764328978053 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_textract_queue.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_textract_queue.sql:null:b09f69c823037b82964dadabe2edf99525026690:create

create or replace editionable synonym halo.gom_textract_queue for halodb.vw_gom_textract_queue;

