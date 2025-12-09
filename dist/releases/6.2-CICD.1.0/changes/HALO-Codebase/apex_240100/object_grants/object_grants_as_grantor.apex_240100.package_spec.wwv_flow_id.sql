-- liquibase formatted sql
-- changeset APEX_240100:1764324104681 stripComments:false  logicalFilePath:HALO-Codebase\apex_240100\object_grants\object_grants_as_grantor.apex_240100.package_spec.wwv_flow_id.sql
-- sqlcl_snapshot src/database/apex_240100/object_grants/object_grants_as_grantor.apex_240100.package_spec.wwv_flow_id.sql:null:ced84dcf602532f1c37f26b53b4096310660d5b6:create

grant execute on apex_240100.wwv_flow_id to flows_files;

grant execute on apex_240100.wwv_flow_id to halo;

grant execute on apex_240100.wwv_flow_id to public;

