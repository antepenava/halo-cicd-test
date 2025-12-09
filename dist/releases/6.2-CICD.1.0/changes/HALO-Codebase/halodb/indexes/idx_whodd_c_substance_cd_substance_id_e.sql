-- liquibase formatted sql
-- changeset HALODB:1764329276144 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_substance_cd_substance_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_substance_cd_substance_id_e.sql:null:44db8f8a882421ac4e120e057e930148cc63a19c:create

create index halodb.idx_whodd_c_substance_cd_substance_id_e on
    halodb.whodd_c_substance_cd (
        substance_id,
        entity_id
    );

