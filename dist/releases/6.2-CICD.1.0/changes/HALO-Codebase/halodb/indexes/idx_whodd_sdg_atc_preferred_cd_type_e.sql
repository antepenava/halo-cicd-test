-- liquibase formatted sql
-- changeset HALODB:1764329283865 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_atc_preferred_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_atc_preferred_cd_type_e.sql:null:f2f6219444caefc1d0586ece4af58cb1643c12c0:create

create index halodb.idx_whodd_sdg_atc_preferred_cd_type_e on
    halodb.whodd_sdg_atc_preferred_cd (
        cd_type,
        entity_id
    );

