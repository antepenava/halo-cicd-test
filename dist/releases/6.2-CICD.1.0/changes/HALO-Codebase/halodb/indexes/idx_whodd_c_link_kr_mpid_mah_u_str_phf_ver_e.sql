-- liquibase formatted sql
-- changeset HALODB:1764329268365 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_kr_mpid_mah_u_str_phf_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_kr_mpid_mah_u_str_phf_ver_e.sql:null:3d29e87438c56d0605bfbd1ebf80a2f091064108:create

create index halodb.idx_whodd_c_link_kr_mpid_mah_u_str_phf_ver_e on
    halodb.whodd_c_link_korea_mpid ( upper(marketing_auth_holder),
        strength_text,
        pharm_form,
        whodd_c_link_korea_version_id,
        entity_id
    );

