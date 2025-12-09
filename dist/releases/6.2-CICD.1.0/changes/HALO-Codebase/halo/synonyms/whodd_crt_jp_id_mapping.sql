-- liquibase formatted sql
-- changeset HALO:1764329007746 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_crt_jp_id_mapping.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_crt_jp_id_mapping.sql:null:6f9032eb9757d9c60c2db45df35c72460dee3be6:create

create or replace editionable synonym halo.whodd_crt_jp_id_mapping for halodb.vw_whodd_crt_jp_id_mapping;

