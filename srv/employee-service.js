const cds = require("@sap/cds");


module.exports = srv =>{
    srv.before('CREATE','Emplpoyees', req=>{
        req.data.createdAt = new Date();

        if(req.user && req.User.attr && req.user.attr.email){
            req.data.createdBy = req.user.attr.email;
        }else{
            req.data.createdBy = req.user.id;
        }
    });

    
}