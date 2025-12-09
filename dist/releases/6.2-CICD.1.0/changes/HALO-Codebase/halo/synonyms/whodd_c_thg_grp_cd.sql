-- liquibase formatted sql
-- changeset HALO:1764329006432 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_thg_grp_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_thg_grp_cd.sql:null:6e4ebb13ea646661d1b491a75d9868c8ace08179:create

create or replace editionable synonym halo.whodd_c_thg_grp_cd for halodb.vw_whodd_c_thg_grp_cd;

