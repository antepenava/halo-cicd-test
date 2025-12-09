create index halodb.idx_mpd_sp_product_type_fk on
    halodb.mpd_sp (
        product_type_id
    );


-- sqlcl_snapshot {"hash":"b43f79a53edb8b62c2843b20218c43b3a6ca820a","type":"INDEX","name":"IDX_MPD_SP_PRODUCT_TYPE_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_PRODUCT_TYPE_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRODUCT_TYPE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}