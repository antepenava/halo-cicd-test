-- liquibase formatted sql
-- changeset HALODB:1764246570415 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.table.idf_drug_jp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.table.idf_drug_jp_delete_log.sql:null:c9e8a8405d9579983f5758236f84878c862820fb:create

grant select on halodb.idf_drug_jp_delete_log to halo;

