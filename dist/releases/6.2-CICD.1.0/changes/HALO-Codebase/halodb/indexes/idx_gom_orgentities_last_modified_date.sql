-- liquibase formatted sql
-- changeset HALODB:1764329134116 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentities_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentities_last_modified_date.sql:null:5dfbc96706b841807a9b710a753a4cbf60fd338c:create

create index halodb.idx_gom_orgentities_last_modified_date on
    halodb.gom_orgentities (
        last_modified_date
    );

