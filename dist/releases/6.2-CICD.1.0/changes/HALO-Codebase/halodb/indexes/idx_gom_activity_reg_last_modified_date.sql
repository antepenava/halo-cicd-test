-- liquibase formatted sql
-- changeset HALODB:1764329107601 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_activity_reg_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_activity_reg_last_modified_date.sql:null:56941d0923691156e47fbcfad75505f9abd275d0:create

create index halodb.idx_gom_activity_reg_last_modified_date on
    halodb.gom_activity_reg (
        last_modified_date
    );

