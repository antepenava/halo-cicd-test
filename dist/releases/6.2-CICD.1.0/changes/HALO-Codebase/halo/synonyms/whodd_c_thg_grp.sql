-- liquibase formatted sql
-- changeset HALO:1764329006364 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_thg_grp.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_thg_grp.sql:null:254c1a304b3ba72a238cf2ec663f8eaa645c6293:create

create or replace editionable synonym halo.whodd_c_thg_grp for halodb.vw_whodd_c_thg_grp;

