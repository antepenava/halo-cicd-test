-- liquibase formatted sql
-- changeset APEX_240100:1764243442312 stripComments:false  logicalFilePath:HALO-Codebase\apex_240100\object_grants\object_grants_as_grantor.apex_240100.table.wwv_flow_worksheet_rpts.sql
-- sqlcl_snapshot src/database/apex_240100/object_grants/object_grants_as_grantor.apex_240100.table.wwv_flow_worksheet_rpts.sql:null:f500730640fa50ff0430de54f0fa772127c75844:create

grant delete on apex_240100.wwv_flow_worksheet_rpts to halo;

grant insert on apex_240100.wwv_flow_worksheet_rpts to halo;

grant select on apex_240100.wwv_flow_worksheet_rpts to halo;

grant select on apex_240100.wwv_flow_worksheet_rpts to halodb;

grant update on apex_240100.wwv_flow_worksheet_rpts to halo;

