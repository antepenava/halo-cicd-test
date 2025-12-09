-- liquibase formatted sql
-- changeset HALODB:1764329113087 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_data_loader_staging_final_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_data_loader_staging_final_id.sql:null:0349d46d2a42a01957dfb279cd81682925760beb:create

create unique index halodb.idx_gom_data_loader_staging_final_id on
    halodb.gom_data_loader_staging_final (
        id
    );

