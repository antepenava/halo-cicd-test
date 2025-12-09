-- liquibase formatted sql
-- changeset HALODB:1764246601063 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_atc_text.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_atc_text.sql:null:cf109e787a36bd84791124f07e0ac97a61b0de19:create

grant delete on halodb.vw_whodd_b_atc_text to halo;

grant insert on halodb.vw_whodd_b_atc_text to halo;

grant select on halodb.vw_whodd_b_atc_text to halo with grant option;

grant select on halodb.vw_whodd_b_atc_text to interface_datamart with grant option;

grant update on halodb.vw_whodd_b_atc_text to halo;

