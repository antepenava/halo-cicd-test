-- liquibase formatted sql
-- changeset HALO:1764329000349 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\sales_mart_dataqueryrun_dec_ll.sql
-- sqlcl_snapshot src/database/halo/synonyms/sales_mart_dataqueryrun_dec_ll.sql:null:a0c1c7c41d884d32dbb8500529d4af1bcd9bd2bb:create

create or replace editionable synonym halo.sales_mart_dataqueryrun_dec_ll for halodb.vw_sales_mart_dataqueryrun_dec_ll;

