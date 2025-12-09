-- liquibase formatted sql
-- changeset HALO:1764329005784 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_prod_type_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_prod_type_cd.sql:null:46609a78e52d41ca7f20589b305c3971fb2079bc:create

create or replace editionable synonym halo.whodd_c_prod_type_cd for halodb.vw_whodd_c_prod_type_cd;

