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


-- sqlcl_snapshot {"hash":"1eb8b12b3206f6c2624d239821579c8aa9afbcfd","type":"TRIGGER","name":"TRG_GOM_ORGENTITY_X_ORGENTITY_MVREFRESH","schemaName":"HALODB","sxml":""}