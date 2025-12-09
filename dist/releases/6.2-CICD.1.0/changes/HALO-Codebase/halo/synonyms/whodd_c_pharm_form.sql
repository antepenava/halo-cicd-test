-- liquibase formatted sql
-- changeset HALO:1764329005310 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_pharm_form.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_pharm_form.sql:null:7e082c2588b4034de5dbc89db014cfd977fdb114:create

create or replace editionable synonym halo.whodd_c_pharm_form for halodb.vw_whodd_c_pharm_form;

