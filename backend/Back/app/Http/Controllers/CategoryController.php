<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Category;
use App\Permissions\Abilities;
use Exception;
class CategoryController extends Controller
{
    public function index() {
        $categories = Category::paginate(10);
        return response()->json($categories , 200);
    }

    public function show($id) {
        $categories = Category::find($id);
        if ($categories) {
            return response()->json($categories , 200);
        } else  {
            return response()->json('the category not found');
        }
    }

    public function store(Request $request)  {
        if($request->user()->tokenCan(Abilities::User)){
            return response()->json([
                'message' => 'you are not authorized'
            ]);
        }
        try {
            $validated = $request->validate ([
                'name' => 'required|unique:categories,name'
            ]);
            $category = new Category();
            $category->name = $request->name;
            $category->save();
            return response()->json('category added' , 201);
        }catch(Exception $e){
            return response()->json($e , 500);
        }
    }

    public function update(Request $request, $id){
        if($request->user()->tokenCan(Abilities::User)){
            return response()->json([
                'message' => 'you are not authorized'
            ]);
        }
        try{
            $validated = $request->validate ([
                'name' => 'required|unique:categories,name',
            ]);
           Category::where('id' , $id)->update(['name' => $request->name]);
           return response()->json('category updated' , 200);
        }catch(Exception $e){
            return response()->json($e , 500);
        }
    }

    public function delete(Request $request, $id) {
        if($request->user()->tokenCan(Abilities::User)){
            return response()->json([
                'message' => 'you are not authorized'
            ]);
        }
        $category =Category::find($id);
        if($category){
            $category->delete();
            return response()->json('category deleted');
        } else {
            return response()->json('category not found');
    }
}
}
