create or replace editionable trigger halodb.trg_gom_rms_x_product_oldpk before
    insert on halodb.gom_rms_x_product
    for each row
begin
    if :new.rxp_id is null then
        select
            halo.gom_rms_x_product_seq.nextval
        into :new.rxp_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_rms_x_product_oldpk enable;


-- sqlcl_snapshot {"hash":"5e11c120cd75e7e6f7e67a582d98f0e903cbc43b","type":"TRIGGER","name":"TRG_GOM_RMS_X_PRODUCT_OLDPK","schemaName":"HALODB","sxml":""}