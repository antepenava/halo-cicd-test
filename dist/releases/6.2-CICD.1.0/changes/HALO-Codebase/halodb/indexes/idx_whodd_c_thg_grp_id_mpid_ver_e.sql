-- liquibase formatted sql
-- changeset HALODB:1764329276879 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_thg_grp_id_mpid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_thg_grp_id_mpid_ver_e.sql:null:984900c639dc1962d55030cbded805e561b2bae2:create

create unique index halodb.idx_whodd_c_thg_grp_id_mpid_ver_e on
    halodb.whodd_c_thg_grp (
        thg_grp_id,
        med_prod_id,
        whodd_c_version_id,
        entity_id
    );

