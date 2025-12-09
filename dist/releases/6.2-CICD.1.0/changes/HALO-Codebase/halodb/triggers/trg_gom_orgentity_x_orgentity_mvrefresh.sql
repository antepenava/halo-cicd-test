-- liquibase formatted sql
-- changeset HALODB:1764329806969 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_orgentity_x_orgentity_mvrefresh.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_orgentity_x_orgentity_mvrefresh.sql:null:6749ca8e52beae0004eac38f006107ab85abd40f:create

create or replace editionable trigger halodb.trg_gom_orgentity_x_orgentity_mvrefresh after
    insert or update or delete on halodb.gom_orgentity_x_orgentity
    for each row
declare
    l_job binary_integer;
begin
    dbms_job.submit(l_job, 'DBMS_MVIEW.REFRESH(list => ''MV_ORGANIZATION_ACCESS'', method => ''C'') ;');
end;
/

alter trigger halodb.trg_gom_orgentity_x_orgentity_mvrefresh disable;

