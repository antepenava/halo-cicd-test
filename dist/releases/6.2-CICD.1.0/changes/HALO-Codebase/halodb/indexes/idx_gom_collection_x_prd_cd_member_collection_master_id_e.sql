-- liquibase formatted sql
-- changeset HALODB:1764329110680 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_cd_member_collection_master_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_cd_member_collection_master_id_e.sql:null:4bdf5bfaffd5a574cbe74afc0bde4f6ca4b97bc5:create

create index halodb.idx_gom_collection_x_prd_cd_member_collection_master_id_e on
    halodb.gom_collection_x_prd (
        member_collection_master_id,
        entity_id
    );

