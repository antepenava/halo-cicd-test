-- liquibase formatted sql
-- changeset HALODB:1764246586582 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_icsr_rep_prod_event_lst.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_icsr_rep_prod_event_lst.sql:null:b47e2538995e36386db3a553c2a1751e792d1977:create

grant delete on halodb.vw_icsr_rep_prod_event_lst to halo;

grant insert on halodb.vw_icsr_rep_prod_event_lst to halo;

grant select on halodb.vw_icsr_rep_prod_event_lst to halo with grant option;

grant select on halodb.vw_icsr_rep_prod_event_lst to interface_datamart with grant option;

grant update on halodb.vw_icsr_rep_prod_event_lst to halo;

