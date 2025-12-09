-- liquibase formatted sql
-- changeset HALO:1764329006797 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_unit_l_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_unit_l_cd.sql:null:e25d55007ed7e659e1aab2460c699053cf0cd221:create

create or replace editionable synonym halo.whodd_c_unit_l_cd for halodb.vw_whodd_c_unit_l_cd;

