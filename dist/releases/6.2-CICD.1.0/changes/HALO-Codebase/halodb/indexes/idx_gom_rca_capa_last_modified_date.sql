-- liquibase formatted sql
-- changeset HALODB:1764329139497 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rca_capa_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rca_capa_last_modified_date.sql:null:767c15d85a04430d541bbd778e13b5d54838bf0d:create

create index halodb.idx_gom_rca_capa_last_modified_date on
    halodb.gom_rca_capa (
        last_modified_date
    );

