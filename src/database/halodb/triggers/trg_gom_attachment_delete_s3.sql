create or replace editionable trigger halodb.trg_gom_attachment_delete_s3 after
    delete on halodb.gom_attachment
    for each row
begin
    if :new.object_store_ref_key is not null then
        halo.gom_delete_s3_object(:old.object_store_ref_key);
    end if;
end;
/

alter trigger halodb.trg_gom_attachment_delete_s3 enable;


-- sqlcl_snapshot {"hash":"c70c2311cf838e1df06285eab77b32fd5c93f490","type":"TRIGGER","name":"TRG_GOM_ATTACHMENT_DELETE_S3","schemaName":"HALODB","sxml":""}