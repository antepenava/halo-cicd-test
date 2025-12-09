create unique index halodb.gom_rms_x_product_con on
    halodb.gom_rms_x_product (
        rxp_rmsid,
        rxp_productid,
        rms_revision,
        entity_id
    );


-- sqlcl_snapshot {"hash":"5e738f8ca4caa2b4163d438395331b22fabd044a","type":"INDEX","name":"GOM_RMS_X_PRODUCT_CON","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_RMS_X_PRODUCT_CON</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_RMS_X_PRODUCT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RXP_RMSID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>RXP_PRODUCTID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>RMS_REVISION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}