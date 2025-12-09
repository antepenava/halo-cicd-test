-- liquibase formatted sql
-- changeset APEX_240100:1764243442155 stripComments:false  logicalFilePath:HALO-Codebase\apex_240100\object_grants\object_grants_as_grantor.apex_240100.table.wwv_flow_worksheet_pivot_agg.sql
-- sqlcl_snapshot src/database/apex_240100/object_grants/object_grants_as_grantor.apex_240100.table.wwv_flow_worksheet_pivot_agg.sql:null:e663c7879b1a0d3238c74f013461cbe20fc99ab9:create

grant delete on apex_240100.wwv_flow_worksheet_pivot_agg to halo;

grant insert on apex_240100.wwv_flow_worksheet_pivot_agg to halo;

grant select on apex_240100.wwv_flow_worksheet_pivot_agg to halo;

grant select on apex_240100.wwv_flow_worksheet_pivot_agg to halodb;

