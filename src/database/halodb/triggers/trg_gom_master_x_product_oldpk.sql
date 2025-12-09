create or replace editionable trigger halodb.trg_gom_master_x_product_oldpk before
    insert on halodb.gom_process_master_x_product
    for each row
begin
    if :new.oxp_id is null then
        select
            halo.gom_orgentity_x_product_seq.nextval
        into :new.oxp_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_master_x_product_oldpk enable;


-- sqlcl_snapshot {"hash":"9e50b02fd0e7bb9da178556419c7554cebf20dc8","type":"TRIGGER","name":"TRG_GOM_MASTER_X_PRODUCT_OLDPK","schemaName":"HALODB","sxml":""}