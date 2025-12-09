-- liquibase formatted sql
-- changeset HALODB:1764329134471 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentities_temp_audit_orgentities_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentities_temp_audit_orgentities_id.sql:null:b9d36d7e4aa295bc57feb7151e77b2f2b3965005:create

create index halodb.idx_gom_orgentities_temp_audit_orgentities_id on
    halodb.gom_orgentities_temp_audit (
        orgentities_id
    );

