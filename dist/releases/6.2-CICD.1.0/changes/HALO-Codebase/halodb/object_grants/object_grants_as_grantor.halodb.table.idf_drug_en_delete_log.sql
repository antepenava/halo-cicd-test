-- liquibase formatted sql
-- changeset HALODB:1764246570383 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.table.idf_drug_en_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.table.idf_drug_en_delete_log.sql:null:db9ed81e637eec3be5d6b0b85d4bb6ec2884b14c:create

grant select on halodb.idf_drug_en_delete_log to halo;

