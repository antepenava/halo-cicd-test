-- liquibase formatted sql
-- changeset HALODB:1764246601105 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_atc_text_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_atc_text_cd.sql:null:415ae681e6b4fcb618773e14c14298bd9348af0b:create

grant delete on halodb.vw_whodd_b_atc_text_cd to halo;

grant insert on halodb.vw_whodd_b_atc_text_cd to halo;

grant select on halodb.vw_whodd_b_atc_text_cd to halo;

grant select on halodb.vw_whodd_b_atc_text_cd to interface_datamart;

grant update on halodb.vw_whodd_b_atc_text_cd to halo;

