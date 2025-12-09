-- liquibase formatted sql
-- changeset HALODB:1764246570351 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.table.idf_drug_combined_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.table.idf_drug_combined_delete_log.sql:null:2c2eca202660b7fce6f894d94daaa9067acf63a1:create

grant select on halodb.idf_drug_combined_delete_log to halo;

