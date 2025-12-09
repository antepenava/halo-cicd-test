-- liquibase formatted sql
-- changeset HALODB:1764246570478 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.table.idf_id_mapping_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.table.idf_id_mapping_delete_log.sql:null:fe73e2c587563a8d69d6fe850ff31d1fbc58f1e7:create

grant select on halodb.idf_id_mapping_delete_log to halo;

