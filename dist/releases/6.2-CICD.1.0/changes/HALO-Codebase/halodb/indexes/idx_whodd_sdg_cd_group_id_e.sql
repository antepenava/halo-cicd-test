-- liquibase formatted sql
-- changeset HALODB:1764329284062 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_cd_group_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_cd_group_id_e.sql:null:24230f4c9fce138239d38740bdefe16aee0107b1:create

create index halodb.idx_whodd_sdg_cd_group_id_e on
    halodb.whodd_sdg_cd (
        group_id,
        entity_id
    );

