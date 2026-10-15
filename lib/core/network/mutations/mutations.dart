const String signInMutation = r'''
  mutation SignIn($input: SignInInput!) {
    signIn(input: $input) {
      user {
        id
        role
        refreshToken
        organizationId
        storeId
      }
      jwt
    }
  }
''';
const String signOutMutation = '''
  mutation SignOut {
    signOut
  }
''';
const String signUpMutation = '''
  mutation SignUp(\$input: SignUpInput!) {
    signUp(input: \$input) {
      id
      username
      nickname
    }
  }
''';
const String getAllPayementMethods = '''
query getAllMethodPayment {
  getManyPaymentMethodList {
    data {
      isActive
      name
      icon
      id
    }
  }
}
''';
const String createPaymentMethod = r'''
mutation CreatePaymentMethod($input: [CreatePaymentMethodInput!]!) {
  createPaymentMethod(input: $input) {
    name
    icon
    isActive
  }
}
''';
const String updatePaymentMethodMutation = r'''
mutation UpdatePaymentMethod($updatePaymentMethodId: String!, $input: UpdatePaymentMethodInput!) {
  updatePaymentMethod(id: $updatePaymentMethodId, input: $input)
}
''';
const String findAllZonesMutation = '''
      query FindAllZone(\$input: GetManyInput) {
        findAllZone(input: \$input) {
          data {
            id
            image
            name
            status
            tables {
              capacity
              id
              name
              state
            }
          }
        }
      }
    ''';
const String getCategoriesMutation = '''
query GetManyCategoryList {
  getManyCategoryList {
    data {
      id
      name
    }
    count
  }
}
''';
const String getAllCatalogsQuery = '''
query GetManyMenuList {
  getManyMenuList {
    data {
      name
      enabled
      id
      itemsCount
      categories {
      id
        menuItems {
          type
        }
      }
      
    }
  }
}''';
String getManyCategoryListQuery(String? menuId) => '''
  query GetManyCategoryList(\$menuId: String!) {
    getManyCategoryList(menuId: \$menuId) {
      data {
        id
        name
        itemsCount
        enabled
      menuItems {
        type
      }
      }
    }
  }
''';
String getSubcategoriesByCategoryQuery(String? categoryId) => '''
  query GetSubcategoriesByCategory(\$categoryId: String!) {
    getSubcategoriesByCategory(categoryId: \$categoryId) {
      id
      name
      itemsCount
      enabled
    }
  }
''';
String updateMenuMutation(String? updateMenuId) => '''
  mutation UpdateMenu(\$updateMenuId: String!, \$input: UpdateMenuInput!) {
    updateMenu(id: \$updateMenuId, input: \$input)
  }
''';
const String enableMenuMutation = r'''
  mutation EnableMenu($menuId: String!) {
    enableMenu(menuId: $menuId) {
      id
    }
  }
''';
const String duplicateMenuMutation = r'''
  mutation DuplicateMenu($menuId: String!) {
    duplicateMenu(menuId: $menuId) {
      name
    }
  }
''';
const String getManyMenuItemsListQuery = r'''
  query GetManyMenuItemsList {
    getManyMenuItemsList {
      data {
        priceTax
        priceTaxed
        name
        minIngredients
        maxIngredients
        enabled
        image
        description
      }
    }
  }
''';
const String toggleEnabledCategoryMutation = r'''
  mutation ToggleEnabledCategory($categoryId: String!, $menuId: String!) {
    toggleEnabledCategory(categoryId: $categoryId, menuId: $menuId) {
      id
    }
  }
''';

const String createItemExtraOrChoiceMutation = r'''
  mutation CreateItemExtraOrChoice($input: CreateChoicesExtraItemInput!, $type: MenuItemType!) {
    createItemExtraOrChoice(input: $input, type: $type) {
      id
    }
  }
''';

const String getItemsByMenuQuery = r'''
  query GetItemsByMenu($menuId: String!) {
    getItemsByMenu(menuId: $menuId) {
      data {
        name
        priceTax
        priceTaxed
        id
        description
        enabled
        type
        children {
          name
          type
        }
      }
    }
  }
''';

const String toggleItemEnabledMutation = r'''
  mutation ToggleItemEnabled($categoryId: String!, $toggleItemEnabledId: String!, $parentId: String) {
    toggleItemEnabled(categoryId: $categoryId, id: $toggleItemEnabledId, parentId: $parentId) {
      id
      enabled
    }
  }
''';

const String getExtraOrChoiceByMenuQuery = r'''
  query GetExtraOrChoiceByMenu($menuId: String!, $type: MenuItemType!) {
    getExtraOrChoiceByMenu(menuId: $menuId, type: $type) {
      data {
        priceTaxed
        priceTax
        name
        id
        enabled
        description
      }
    }
  }
''';

const String updateExtraOrChoiceMutation = r'''
  mutation UpdateExtraOrChoice($updateExtraOrChoiceId: String!, $input: UpdateMenuItemInput!) {
    updateExtraOrChoice(id: $updateExtraOrChoiceId, input: $input) {
      id
      name
      description
      priceTaxed
      priceTax
      enabled
    }
  }
''';
