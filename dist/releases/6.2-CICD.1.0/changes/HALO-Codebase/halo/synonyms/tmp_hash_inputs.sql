-- liquibase formatted sql
-- changeset HALO:1764329001997 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\tmp_hash_inputs.sql
-- sqlcl_snapshot src/database/halo/synonyms/tmp_hash_inputs.sql:null:bf3a01c333506c86bd7dd21259c18c1d8dcef769:create

create or replace editionable synonym halo.tmp_hash_inputs for halodb.vw_tmp_hash_inputs;

