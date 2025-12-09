-- liquibase formatted sql
-- changeset HALO:1764329005714 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_prod_type.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_prod_type.sql:null:757adcfa5333aa6d6827e586128e6988629932d4:create

create or replace editionable synonym halo.whodd_c_prod_type for halodb.vw_whodd_c_prod_type;

